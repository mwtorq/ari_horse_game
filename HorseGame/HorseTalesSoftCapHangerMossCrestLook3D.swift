import SceneKit
import UIKit

/// Soft HT SoftCapHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWTBlooms(on: root)
        addJWTStems(on: root)
        addJWTLeaves(on: root)
        addJWTBees(on: root)
        addJWTDew(on: root)
        addJWTGrass(on: root)
        addJWTButterfly(on: root)
        addJWTStone(on: root)
        addJWTSoil(on: root)
        addJWTCloth(on: root)
        addJWTBase(on: root)
        addJWTShadow(on: root)
        polishSoftCapHangerMossCrestMaterials(on: root)
    }

    private static func addJWTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWTStems(on root: SCNNode) {
        if root.childNode(withName: "htJWTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWTBees(on root: SCNNode) {
        if root.childNode(withName: "htJWTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWTDew(on root: SCNNode) {
        if root.childNode(withName: "htJWTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWTStone(on root: SCNNode) {
        if root.childNode(withName: "htJWTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWTBase(on root: SCNNode) {
        if root.childNode(withName: "htJWTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
