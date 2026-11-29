import SceneKit
import UIKit

/// Soft HT SoftDalmarBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDalmarBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFADBlooms(on: root)
        addFADStems(on: root)
        addFADLeaves(on: root)
        addFADBees(on: root)
        addFADDew(on: root)
        addFADGrass(on: root)
        addFADButterfly(on: root)
        addFADStone(on: root)
        addFADSoil(on: root)
        addFADCloth(on: root)
        addFADBase(on: root)
        addFADShadow(on: root)
        polishSoftDalmarBootMossCrestMaterials(on: root)
    }

    private static func addFADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDalmarBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFADStems(on root: SCNNode) {
        if root.childNode(withName: "htFADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDalmarBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDalmarBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFADBees(on root: SCNNode) {
        if root.childNode(withName: "htFADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDalmarBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFADDew(on root: SCNNode) {
        if root.childNode(withName: "htFADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDalmarBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFADGrass(on root: SCNNode) {
        if root.childNode(withName: "htFADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDalmarBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDalmarBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFADStone(on root: SCNNode) {
        if root.childNode(withName: "htFADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDalmarBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFADSoil(on root: SCNNode) {
        if root.childNode(withName: "htFADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDalmarBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFADCloth(on root: SCNNode) {
        if root.childNode(withName: "htFADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDalmarBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFADBase(on root: SCNNode) {
        if root.childNode(withName: "htFADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDalmarBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFADShadow(on root: SCNNode) {
        if root.childNode(withName: "htFADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFADShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDalmarBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDalmarBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
