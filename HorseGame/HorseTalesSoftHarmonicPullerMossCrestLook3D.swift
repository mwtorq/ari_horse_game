import SceneKit
import UIKit

/// Soft HT SoftHarmonicPullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarmonicPullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETDBlooms(on: root)
        addETDStems(on: root)
        addETDLeaves(on: root)
        addETDBees(on: root)
        addETDDew(on: root)
        addETDGrass(on: root)
        addETDButterfly(on: root)
        addETDStone(on: root)
        addETDSoil(on: root)
        addETDCloth(on: root)
        addETDBase(on: root)
        addETDShadow(on: root)
        polishSoftHarmonicPullerMossCrestMaterials(on: root)
    }

    private static func addETDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarmonicPullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETDStems(on root: SCNNode) {
        if root.childNode(withName: "htETDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarmonicPullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarmonicPullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETDBees(on root: SCNNode) {
        if root.childNode(withName: "htETDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarmonicPullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETDDew(on root: SCNNode) {
        if root.childNode(withName: "htETDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarmonicPullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETDGrass(on root: SCNNode) {
        if root.childNode(withName: "htETDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarmonicPullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarmonicPullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETDStone(on root: SCNNode) {
        if root.childNode(withName: "htETDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarmonicPullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETDSoil(on root: SCNNode) {
        if root.childNode(withName: "htETDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHarmonicPullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETDCloth(on root: SCNNode) {
        if root.childNode(withName: "htETDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHarmonicPullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETDBase(on root: SCNNode) {
        if root.childNode(withName: "htETDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHarmonicPullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETDShadow(on root: SCNNode) {
        if root.childNode(withName: "htETDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHarmonicPullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarmonicPullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
