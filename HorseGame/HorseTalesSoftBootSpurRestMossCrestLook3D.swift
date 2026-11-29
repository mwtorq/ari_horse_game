import SceneKit
import UIKit

/// Soft HT SoftBootSpurRestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootSpurRestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGDBlooms(on: root)
        addIGDStems(on: root)
        addIGDLeaves(on: root)
        addIGDBees(on: root)
        addIGDDew(on: root)
        addIGDGrass(on: root)
        addIGDButterfly(on: root)
        addIGDStone(on: root)
        addIGDSoil(on: root)
        addIGDCloth(on: root)
        addIGDBase(on: root)
        addIGDShadow(on: root)
        polishSoftBootSpurRestMossCrestMaterials(on: root)
    }

    private static func addIGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootSpurRestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGDStems(on root: SCNNode) {
        if root.childNode(withName: "htIGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootSpurRestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootSpurRestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGDBees(on root: SCNNode) {
        if root.childNode(withName: "htIGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootSpurRestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGDDew(on root: SCNNode) {
        if root.childNode(withName: "htIGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootSpurRestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootSpurRestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootSpurRestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGDStone(on root: SCNNode) {
        if root.childNode(withName: "htIGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootSpurRestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootSpurRestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootSpurRestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGDBase(on root: SCNNode) {
        if root.childNode(withName: "htIGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootSpurRestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootSpurRestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootSpurRestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
