import SceneKit
import UIKit

/// Soft HT SoftTrunkStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrunkStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUfqBlooms(on: root)
        addUfqStems(on: root)
        addUfqLeaves(on: root)
        addUfqBees(on: root)
        addUfqDew(on: root)
        addUfqGrass(on: root)
        addUfqButterfly(on: root)
        addUfqStone(on: root)
        addUfqSoil(on: root)
        addUfqCloth(on: root)
        addUfqBase(on: root)
        addUfqShadow(on: root)
        polishSoftTrunkStrapMossCrestMaterials(on: root)
    }

    private static func addUfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrunkStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUfqStems(on root: SCNNode) {
        if root.childNode(withName: "htUfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrunkStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrunkStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUfqBees(on root: SCNNode) {
        if root.childNode(withName: "htUfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrunkStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUfqDew(on root: SCNNode) {
        if root.childNode(withName: "htUfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrunkStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htUfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrunkStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrunkStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUfqStone(on root: SCNNode) {
        if root.childNode(withName: "htUfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrunkStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htUfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrunkStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htUfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrunkStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUfqBase(on root: SCNNode) {
        if root.childNode(withName: "htUfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrunkStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htUfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrunkStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrunkStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
