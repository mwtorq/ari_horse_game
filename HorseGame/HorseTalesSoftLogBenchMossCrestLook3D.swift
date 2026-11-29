import SceneKit
import UIKit

/// Soft HT SoftLogBenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLogBenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSkoBlooms(on: root)
        addSkoStems(on: root)
        addSkoLeaves(on: root)
        addSkoBees(on: root)
        addSkoDew(on: root)
        addSkoGrass(on: root)
        addSkoButterfly(on: root)
        addSkoStone(on: root)
        addSkoSoil(on: root)
        addSkoCloth(on: root)
        addSkoBase(on: root)
        addSkoShadow(on: root)
        polishSoftLogBenchMossCrestMaterials(on: root)
    }

    private static func addSkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLogBenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkoStems(on root: SCNNode) {
        if root.childNode(withName: "htSkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLogBenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLogBenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSkoBees(on root: SCNNode) {
        if root.childNode(withName: "htSkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLogBenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkoDew(on root: SCNNode) {
        if root.childNode(withName: "htSkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLogBenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htSkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLogBenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLogBenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkoStone(on root: SCNNode) {
        if root.childNode(withName: "htSkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLogBenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htSkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLogBenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLogBenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkoBase(on root: SCNNode) {
        if root.childNode(withName: "htSkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLogBenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkoShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLogBenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLogBenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
