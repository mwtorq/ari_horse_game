import SceneKit
import UIKit

/// Soft HT SoftRegulatorOxygenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRegulatorOxygenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXRBlooms(on: root)
        addEXRStems(on: root)
        addEXRLeaves(on: root)
        addEXRBees(on: root)
        addEXRDew(on: root)
        addEXRGrass(on: root)
        addEXRButterfly(on: root)
        addEXRStone(on: root)
        addEXRSoil(on: root)
        addEXRCloth(on: root)
        addEXRBase(on: root)
        addEXRShadow(on: root)
        polishSoftRegulatorOxygenMossCrestMaterials(on: root)
    }

    private static func addEXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRegulatorOxygenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXRStems(on root: SCNNode) {
        if root.childNode(withName: "htEXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRegulatorOxygenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRegulatorOxygenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXRBees(on root: SCNNode) {
        if root.childNode(withName: "htEXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRegulatorOxygenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXRDew(on root: SCNNode) {
        if root.childNode(withName: "htEXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRegulatorOxygenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRegulatorOxygenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRegulatorOxygenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXRStone(on root: SCNNode) {
        if root.childNode(withName: "htEXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRegulatorOxygenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRegulatorOxygenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRegulatorOxygenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXRBase(on root: SCNNode) {
        if root.childNode(withName: "htEXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRegulatorOxygenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRegulatorOxygenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRegulatorOxygenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
