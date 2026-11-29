import SceneKit
import UIKit

/// Soft HT SoftHalterCheekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterCheekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRLBlooms(on: root)
        addHRLStems(on: root)
        addHRLLeaves(on: root)
        addHRLBees(on: root)
        addHRLDew(on: root)
        addHRLGrass(on: root)
        addHRLButterfly(on: root)
        addHRLStone(on: root)
        addHRLSoil(on: root)
        addHRLCloth(on: root)
        addHRLBase(on: root)
        addHRLShadow(on: root)
        polishSoftHalterCheekMossCrestMaterials(on: root)
    }

    private static func addHRLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterCheekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRLStems(on root: SCNNode) {
        if root.childNode(withName: "htHRLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterCheekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterCheekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRLBees(on root: SCNNode) {
        if root.childNode(withName: "htHRLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterCheekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRLDew(on root: SCNNode) {
        if root.childNode(withName: "htHRLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterCheekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterCheekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterCheekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRLStone(on root: SCNNode) {
        if root.childNode(withName: "htHRLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterCheekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterCheekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterCheekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRLBase(on root: SCNNode) {
        if root.childNode(withName: "htHRLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterCheekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterCheekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterCheekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
