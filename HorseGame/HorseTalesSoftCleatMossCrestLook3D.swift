import SceneKit
import UIKit

/// Soft HT SoftCleatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCleatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNtqBlooms(on: root)
        addNtqStems(on: root)
        addNtqLeaves(on: root)
        addNtqBees(on: root)
        addNtqDew(on: root)
        addNtqGrass(on: root)
        addNtqButterfly(on: root)
        addNtqStone(on: root)
        addNtqSoil(on: root)
        addNtqCloth(on: root)
        addNtqBase(on: root)
        addNtqShadow(on: root)
        polishSoftCleatMossCrestMaterials(on: root)
    }

    private static func addNtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCleatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtqStems(on root: SCNNode) {
        if root.childNode(withName: "htNtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCleatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCleatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtqBees(on root: SCNNode) {
        if root.childNode(withName: "htNtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCleatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtqDew(on root: SCNNode) {
        if root.childNode(withName: "htNtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCleatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCleatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCleatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtqStone(on root: SCNNode) {
        if root.childNode(withName: "htNtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCleatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCleatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCleatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtqBase(on root: SCNNode) {
        if root.childNode(withName: "htNtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCleatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCleatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCleatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
