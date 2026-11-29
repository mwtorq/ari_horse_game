import SceneKit
import UIKit

/// Soft HT SoftOakmossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOakmossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOkmBlooms(on: root)
        addOkmStems(on: root)
        addOkmLeaves(on: root)
        addOkmBees(on: root)
        addOkmDew(on: root)
        addOkmGrass(on: root)
        addOkmButterfly(on: root)
        addOkmStone(on: root)
        addOkmSoil(on: root)
        addOkmCloth(on: root)
        addOkmBase(on: root)
        addOkmShadow(on: root)
        polishSoftOakmossCrestMaterials(on: root)
    }

    private static func addOkmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOkmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softOakmossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkmStems(on root: SCNNode) {
        if root.childNode(withName: "htOkmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softOakmossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOkmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOkmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softOakmossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOkmBees(on root: SCNNode) {
        if root.childNode(withName: "htOkmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softOakmossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkmDew(on root: SCNNode) {
        if root.childNode(withName: "htOkmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softOakmossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOkmGrass(on root: SCNNode) {
        if root.childNode(withName: "htOkmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softOakmossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOkmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOkmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softOakmossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkmStone(on root: SCNNode) {
        if root.childNode(withName: "htOkmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softOakmossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOkmSoil(on root: SCNNode) {
        if root.childNode(withName: "htOkmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOakmossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkmCloth(on root: SCNNode) {
        if root.childNode(withName: "htOkmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOakmossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkmBase(on root: SCNNode) {
        if root.childNode(withName: "htOkmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOakmossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkmShadow(on root: SCNNode) {
        if root.childNode(withName: "htOkmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkmShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOakmossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOakmossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
