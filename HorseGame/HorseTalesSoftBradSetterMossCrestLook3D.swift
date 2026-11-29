import SceneKit
import UIKit

/// Soft HT SoftBradSetterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBradSetterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBDBlooms(on: root)
        addDBDStems(on: root)
        addDBDLeaves(on: root)
        addDBDBees(on: root)
        addDBDDew(on: root)
        addDBDGrass(on: root)
        addDBDButterfly(on: root)
        addDBDStone(on: root)
        addDBDSoil(on: root)
        addDBDCloth(on: root)
        addDBDBase(on: root)
        addDBDShadow(on: root)
        polishSoftBradSetterMossCrestMaterials(on: root)
    }

    private static func addDBDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBradSetterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBDStems(on root: SCNNode) {
        if root.childNode(withName: "htDBDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBradSetterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBradSetterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBDBees(on root: SCNNode) {
        if root.childNode(withName: "htDBDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBradSetterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBDDew(on root: SCNNode) {
        if root.childNode(withName: "htDBDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBradSetterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBradSetterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBradSetterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBDStone(on root: SCNNode) {
        if root.childNode(withName: "htDBDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBradSetterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBradSetterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBradSetterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBDBase(on root: SCNNode) {
        if root.childNode(withName: "htDBDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBradSetterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBradSetterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBradSetterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
