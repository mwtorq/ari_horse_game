import SceneKit
import UIKit

/// Soft HT SoftHelmetVisorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetVisorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICQBlooms(on: root)
        addICQStems(on: root)
        addICQLeaves(on: root)
        addICQBees(on: root)
        addICQDew(on: root)
        addICQGrass(on: root)
        addICQButterfly(on: root)
        addICQStone(on: root)
        addICQSoil(on: root)
        addICQCloth(on: root)
        addICQBase(on: root)
        addICQShadow(on: root)
        polishSoftHelmetVisorBarnMossCrestMaterials(on: root)
    }

    private static func addICQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetVisorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICQStems(on root: SCNNode) {
        if root.childNode(withName: "htICQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetVisorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetVisorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICQBees(on root: SCNNode) {
        if root.childNode(withName: "htICQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetVisorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICQDew(on root: SCNNode) {
        if root.childNode(withName: "htICQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetVisorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICQGrass(on root: SCNNode) {
        if root.childNode(withName: "htICQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetVisorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetVisorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICQStone(on root: SCNNode) {
        if root.childNode(withName: "htICQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetVisorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICQSoil(on root: SCNNode) {
        if root.childNode(withName: "htICQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetVisorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICQCloth(on root: SCNNode) {
        if root.childNode(withName: "htICQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetVisorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICQBase(on root: SCNNode) {
        if root.childNode(withName: "htICQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetVisorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICQShadow(on root: SCNNode) {
        if root.childNode(withName: "htICQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetVisorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetVisorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
