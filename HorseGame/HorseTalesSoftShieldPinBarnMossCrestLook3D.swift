import SceneKit
import UIKit

/// Soft HT SoftShieldPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPTBlooms(on: root)
        addJPTStems(on: root)
        addJPTLeaves(on: root)
        addJPTBees(on: root)
        addJPTDew(on: root)
        addJPTGrass(on: root)
        addJPTButterfly(on: root)
        addJPTStone(on: root)
        addJPTSoil(on: root)
        addJPTCloth(on: root)
        addJPTBase(on: root)
        addJPTShadow(on: root)
        polishSoftShieldPinBarnMossCrestMaterials(on: root)
    }

    private static func addJPTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPTStems(on root: SCNNode) {
        if root.childNode(withName: "htJPTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPTBees(on root: SCNNode) {
        if root.childNode(withName: "htJPTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPTDew(on root: SCNNode) {
        if root.childNode(withName: "htJPTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPTStone(on root: SCNNode) {
        if root.childNode(withName: "htJPTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPTBase(on root: SCNNode) {
        if root.childNode(withName: "htJPTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
