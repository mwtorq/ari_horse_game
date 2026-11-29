import SceneKit
import UIKit

/// Soft HT SoftMelonCradleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMelonCradleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPRBlooms(on: root)
        addDPRStems(on: root)
        addDPRLeaves(on: root)
        addDPRBees(on: root)
        addDPRDew(on: root)
        addDPRGrass(on: root)
        addDPRButterfly(on: root)
        addDPRStone(on: root)
        addDPRSoil(on: root)
        addDPRCloth(on: root)
        addDPRBase(on: root)
        addDPRShadow(on: root)
        polishSoftMelonCradleMossCrestMaterials(on: root)
    }

    private static func addDPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMelonCradleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPRStems(on root: SCNNode) {
        if root.childNode(withName: "htDPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMelonCradleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMelonCradleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPRBees(on root: SCNNode) {
        if root.childNode(withName: "htDPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMelonCradleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPRDew(on root: SCNNode) {
        if root.childNode(withName: "htDPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMelonCradleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMelonCradleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMelonCradleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPRStone(on root: SCNNode) {
        if root.childNode(withName: "htDPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMelonCradleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMelonCradleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMelonCradleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPRBase(on root: SCNNode) {
        if root.childNode(withName: "htDPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMelonCradleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMelonCradleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMelonCradleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
