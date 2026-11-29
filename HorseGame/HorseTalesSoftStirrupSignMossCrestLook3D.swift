import SceneKit
import UIKit

/// Soft HT SoftStirrupSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXDBlooms(on: root)
        addHXDStems(on: root)
        addHXDLeaves(on: root)
        addHXDBees(on: root)
        addHXDDew(on: root)
        addHXDGrass(on: root)
        addHXDButterfly(on: root)
        addHXDStone(on: root)
        addHXDSoil(on: root)
        addHXDCloth(on: root)
        addHXDBase(on: root)
        addHXDShadow(on: root)
        polishSoftStirrupSignMossCrestMaterials(on: root)
    }

    private static func addHXDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXDStems(on root: SCNNode) {
        if root.childNode(withName: "htHXDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXDBees(on root: SCNNode) {
        if root.childNode(withName: "htHXDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXDDew(on root: SCNNode) {
        if root.childNode(withName: "htHXDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXDStone(on root: SCNNode) {
        if root.childNode(withName: "htHXDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXDBase(on root: SCNNode) {
        if root.childNode(withName: "htHXDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
