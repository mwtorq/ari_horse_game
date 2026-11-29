import SceneKit
import UIKit

/// Soft HT SoftScareFieldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScareFieldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIneBlooms(on: root)
        addIneStems(on: root)
        addIneLeaves(on: root)
        addIneBees(on: root)
        addIneDew(on: root)
        addIneGrass(on: root)
        addIneButterfly(on: root)
        addIneStone(on: root)
        addIneSoil(on: root)
        addIneCloth(on: root)
        addIneBase(on: root)
        addIneShadow(on: root)
        polishSoftScareFieldMossCrestMaterials(on: root)
    }

    private static func addIneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScareFieldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIneStems(on root: SCNNode) {
        if root.childNode(withName: "htIneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScareFieldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScareFieldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIneBees(on root: SCNNode) {
        if root.childNode(withName: "htIneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScareFieldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIneDew(on root: SCNNode) {
        if root.childNode(withName: "htIneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScareFieldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIneGrass(on root: SCNNode) {
        if root.childNode(withName: "htIneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScareFieldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScareFieldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIneStone(on root: SCNNode) {
        if root.childNode(withName: "htIneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScareFieldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIneSoil(on root: SCNNode) {
        if root.childNode(withName: "htIneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScareFieldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIneCloth(on root: SCNNode) {
        if root.childNode(withName: "htIneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScareFieldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIneBase(on root: SCNNode) {
        if root.childNode(withName: "htIneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScareFieldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIneShadow(on root: SCNNode) {
        if root.childNode(withName: "htIneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIneShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScareFieldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScareFieldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
