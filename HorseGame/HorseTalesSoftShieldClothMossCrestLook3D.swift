import SceneKit
import UIKit

/// Soft HT SoftShieldClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOZBlooms(on: root)
        addJOZStems(on: root)
        addJOZLeaves(on: root)
        addJOZBees(on: root)
        addJOZDew(on: root)
        addJOZGrass(on: root)
        addJOZButterfly(on: root)
        addJOZStone(on: root)
        addJOZSoil(on: root)
        addJOZCloth(on: root)
        addJOZBase(on: root)
        addJOZShadow(on: root)
        polishSoftShieldClothMossCrestMaterials(on: root)
    }

    private static func addJOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOZStems(on root: SCNNode) {
        if root.childNode(withName: "htJOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOZBees(on root: SCNNode) {
        if root.childNode(withName: "htJOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOZDew(on root: SCNNode) {
        if root.childNode(withName: "htJOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOZStone(on root: SCNNode) {
        if root.childNode(withName: "htJOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOZBase(on root: SCNNode) {
        if root.childNode(withName: "htJOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
