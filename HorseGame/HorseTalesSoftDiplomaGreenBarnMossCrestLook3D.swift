import SceneKit
import UIKit

/// Soft HT SoftDiplomaGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNPBlooms(on: root)
        addJNPStems(on: root)
        addJNPLeaves(on: root)
        addJNPBees(on: root)
        addJNPDew(on: root)
        addJNPGrass(on: root)
        addJNPButterfly(on: root)
        addJNPStone(on: root)
        addJNPSoil(on: root)
        addJNPCloth(on: root)
        addJNPBase(on: root)
        addJNPShadow(on: root)
        polishSoftDiplomaGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJNPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNPStems(on root: SCNNode) {
        if root.childNode(withName: "htJNPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNPBees(on root: SCNNode) {
        if root.childNode(withName: "htJNPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNPDew(on root: SCNNode) {
        if root.childNode(withName: "htJNPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNPStone(on root: SCNNode) {
        if root.childNode(withName: "htJNPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNPBase(on root: SCNNode) {
        if root.childNode(withName: "htJNPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
