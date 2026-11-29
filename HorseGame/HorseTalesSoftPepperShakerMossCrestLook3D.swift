import SceneKit
import UIKit

/// Soft HT SoftPepperShakerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPepperShakerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWLBlooms(on: root)
        addDWLStems(on: root)
        addDWLLeaves(on: root)
        addDWLBees(on: root)
        addDWLDew(on: root)
        addDWLGrass(on: root)
        addDWLButterfly(on: root)
        addDWLStone(on: root)
        addDWLSoil(on: root)
        addDWLCloth(on: root)
        addDWLBase(on: root)
        addDWLShadow(on: root)
        polishSoftPepperShakerMossCrestMaterials(on: root)
    }

    private static func addDWLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPepperShakerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWLStems(on root: SCNNode) {
        if root.childNode(withName: "htDWLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPepperShakerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPepperShakerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWLBees(on root: SCNNode) {
        if root.childNode(withName: "htDWLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPepperShakerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWLDew(on root: SCNNode) {
        if root.childNode(withName: "htDWLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPepperShakerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPepperShakerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPepperShakerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWLStone(on root: SCNNode) {
        if root.childNode(withName: "htDWLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPepperShakerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPepperShakerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPepperShakerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWLBase(on root: SCNNode) {
        if root.childNode(withName: "htDWLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPepperShakerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPepperShakerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPepperShakerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
