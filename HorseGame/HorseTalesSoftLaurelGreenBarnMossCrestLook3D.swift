import SceneKit
import UIKit

/// Soft HT SoftLaurelGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDTBlooms(on: root)
        addJDTStems(on: root)
        addJDTLeaves(on: root)
        addJDTBees(on: root)
        addJDTDew(on: root)
        addJDTGrass(on: root)
        addJDTButterfly(on: root)
        addJDTStone(on: root)
        addJDTSoil(on: root)
        addJDTCloth(on: root)
        addJDTBase(on: root)
        addJDTShadow(on: root)
        polishSoftLaurelGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDTStems(on root: SCNNode) {
        if root.childNode(withName: "htJDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDTBees(on root: SCNNode) {
        if root.childNode(withName: "htJDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDTDew(on root: SCNNode) {
        if root.childNode(withName: "htJDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDTStone(on root: SCNNode) {
        if root.childNode(withName: "htJDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDTBase(on root: SCNNode) {
        if root.childNode(withName: "htJDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
