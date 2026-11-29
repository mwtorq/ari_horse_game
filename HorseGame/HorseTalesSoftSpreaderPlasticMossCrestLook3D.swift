import SceneKit
import UIKit

/// Soft HT SoftSpreaderPlasticMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpreaderPlasticMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPIBlooms(on: root)
        addEPIStems(on: root)
        addEPILeaves(on: root)
        addEPIBees(on: root)
        addEPIDew(on: root)
        addEPIGrass(on: root)
        addEPIButterfly(on: root)
        addEPIStone(on: root)
        addEPISoil(on: root)
        addEPICloth(on: root)
        addEPIBase(on: root)
        addEPIShadow(on: root)
        polishSoftSpreaderPlasticMossCrestMaterials(on: root)
    }

    private static func addEPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpreaderPlasticMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPIStems(on root: SCNNode) {
        if root.childNode(withName: "htEPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpreaderPlasticMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpreaderPlasticMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPIBees(on root: SCNNode) {
        if root.childNode(withName: "htEPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpreaderPlasticMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPIDew(on root: SCNNode) {
        if root.childNode(withName: "htEPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpreaderPlasticMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpreaderPlasticMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpreaderPlasticMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPIStone(on root: SCNNode) {
        if root.childNode(withName: "htEPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpreaderPlasticMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPISoil(on root: SCNNode) {
        if root.childNode(withName: "htEPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpreaderPlasticMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPICloth(on root: SCNNode) {
        if root.childNode(withName: "htEPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpreaderPlasticMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPIBase(on root: SCNNode) {
        if root.childNode(withName: "htEPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpreaderPlasticMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpreaderPlasticMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpreaderPlasticMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
