import SceneKit
import UIKit

/// Soft HT SoftFenceGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVIBlooms(on: root)
        addGVIStems(on: root)
        addGVILeaves(on: root)
        addGVIBees(on: root)
        addGVIDew(on: root)
        addGVIGrass(on: root)
        addGVIButterfly(on: root)
        addGVIStone(on: root)
        addGVISoil(on: root)
        addGVICloth(on: root)
        addGVIBase(on: root)
        addGVIShadow(on: root)
        polishSoftFenceGateBarnMossCrestMaterials(on: root)
    }

    private static func addGVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVIStems(on root: SCNNode) {
        if root.childNode(withName: "htGVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVIBees(on root: SCNNode) {
        if root.childNode(withName: "htGVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVIDew(on root: SCNNode) {
        if root.childNode(withName: "htGVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVIStone(on root: SCNNode) {
        if root.childNode(withName: "htGVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVISoil(on root: SCNNode) {
        if root.childNode(withName: "htGVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVICloth(on root: SCNNode) {
        if root.childNode(withName: "htGVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVIBase(on root: SCNNode) {
        if root.childNode(withName: "htGVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
