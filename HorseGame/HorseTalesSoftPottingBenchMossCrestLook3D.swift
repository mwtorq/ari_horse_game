import SceneKit
import UIKit

/// Soft HT SoftPottingBenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPottingBenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPRBlooms(on: root)
        addAPRStems(on: root)
        addAPRLeaves(on: root)
        addAPRBees(on: root)
        addAPRDew(on: root)
        addAPRGrass(on: root)
        addAPRButterfly(on: root)
        addAPRStone(on: root)
        addAPRSoil(on: root)
        addAPRCloth(on: root)
        addAPRBase(on: root)
        addAPRShadow(on: root)
        polishSoftPottingBenchMossCrestMaterials(on: root)
    }

    private static func addAPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPottingBenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPRStems(on root: SCNNode) {
        if root.childNode(withName: "htAPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPottingBenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPottingBenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPRBees(on root: SCNNode) {
        if root.childNode(withName: "htAPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPottingBenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPRDew(on root: SCNNode) {
        if root.childNode(withName: "htAPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPottingBenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPottingBenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPottingBenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPRStone(on root: SCNNode) {
        if root.childNode(withName: "htAPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPottingBenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPottingBenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPottingBenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPRBase(on root: SCNNode) {
        if root.childNode(withName: "htAPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPottingBenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPottingBenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPottingBenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
