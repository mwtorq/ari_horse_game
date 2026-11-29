import SceneKit
import UIKit

/// Soft HT SoftMasonBeeTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMasonBeeTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRRBlooms(on: root)
        addDRRStems(on: root)
        addDRRLeaves(on: root)
        addDRRBees(on: root)
        addDRRDew(on: root)
        addDRRGrass(on: root)
        addDRRButterfly(on: root)
        addDRRStone(on: root)
        addDRRSoil(on: root)
        addDRRCloth(on: root)
        addDRRBase(on: root)
        addDRRShadow(on: root)
        polishSoftMasonBeeTubeMossCrestMaterials(on: root)
    }

    private static func addDRRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMasonBeeTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRRStems(on root: SCNNode) {
        if root.childNode(withName: "htDRRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMasonBeeTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMasonBeeTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRRBees(on root: SCNNode) {
        if root.childNode(withName: "htDRRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMasonBeeTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRRDew(on root: SCNNode) {
        if root.childNode(withName: "htDRRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMasonBeeTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMasonBeeTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMasonBeeTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRRStone(on root: SCNNode) {
        if root.childNode(withName: "htDRRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMasonBeeTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonBeeTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonBeeTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRRBase(on root: SCNNode) {
        if root.childNode(withName: "htDRRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonBeeTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonBeeTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMasonBeeTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
