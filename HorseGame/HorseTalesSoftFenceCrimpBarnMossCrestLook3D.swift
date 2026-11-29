import SceneKit
import UIKit

/// Soft HT SoftFenceCrimpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceCrimpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVSBlooms(on: root)
        addGVSStems(on: root)
        addGVSLeaves(on: root)
        addGVSBees(on: root)
        addGVSDew(on: root)
        addGVSGrass(on: root)
        addGVSButterfly(on: root)
        addGVSStone(on: root)
        addGVSSoil(on: root)
        addGVSCloth(on: root)
        addGVSBase(on: root)
        addGVSShadow(on: root)
        polishSoftFenceCrimpBarnMossCrestMaterials(on: root)
    }

    private static func addGVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceCrimpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVSStems(on root: SCNNode) {
        if root.childNode(withName: "htGVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceCrimpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceCrimpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVSBees(on root: SCNNode) {
        if root.childNode(withName: "htGVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceCrimpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVSDew(on root: SCNNode) {
        if root.childNode(withName: "htGVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceCrimpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceCrimpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceCrimpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVSStone(on root: SCNNode) {
        if root.childNode(withName: "htGVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceCrimpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceCrimpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceCrimpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVSBase(on root: SCNNode) {
        if root.childNode(withName: "htGVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceCrimpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceCrimpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceCrimpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
