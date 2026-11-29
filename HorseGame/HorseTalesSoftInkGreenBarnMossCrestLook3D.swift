import SceneKit
import UIKit

/// Soft HT SoftInkGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLDBlooms(on: root)
        addJLDStems(on: root)
        addJLDLeaves(on: root)
        addJLDBees(on: root)
        addJLDDew(on: root)
        addJLDGrass(on: root)
        addJLDButterfly(on: root)
        addJLDStone(on: root)
        addJLDSoil(on: root)
        addJLDCloth(on: root)
        addJLDBase(on: root)
        addJLDShadow(on: root)
        polishSoftInkGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJLDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLDStems(on root: SCNNode) {
        if root.childNode(withName: "htJLDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLDBees(on root: SCNNode) {
        if root.childNode(withName: "htJLDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLDDew(on root: SCNNode) {
        if root.childNode(withName: "htJLDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLDStone(on root: SCNNode) {
        if root.childNode(withName: "htJLDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLDBase(on root: SCNNode) {
        if root.childNode(withName: "htJLDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
