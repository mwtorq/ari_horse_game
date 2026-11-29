import SceneKit
import UIKit

/// Soft HT SoftBrakeLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrakeLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRRBlooms(on: root)
        addCRRStems(on: root)
        addCRRLeaves(on: root)
        addCRRBees(on: root)
        addCRRDew(on: root)
        addCRRGrass(on: root)
        addCRRButterfly(on: root)
        addCRRStone(on: root)
        addCRRSoil(on: root)
        addCRRCloth(on: root)
        addCRRBase(on: root)
        addCRRShadow(on: root)
        polishSoftBrakeLineMossCrestMaterials(on: root)
    }

    private static func addCRRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrakeLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRRStems(on root: SCNNode) {
        if root.childNode(withName: "htCRRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrakeLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrakeLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRRBees(on root: SCNNode) {
        if root.childNode(withName: "htCRRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrakeLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRRDew(on root: SCNNode) {
        if root.childNode(withName: "htCRRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrakeLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrakeLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrakeLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRRStone(on root: SCNNode) {
        if root.childNode(withName: "htCRRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrakeLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrakeLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrakeLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRRBase(on root: SCNNode) {
        if root.childNode(withName: "htCRRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrakeLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrakeLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrakeLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
