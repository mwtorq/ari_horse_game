import SceneKit
import UIKit

/// Soft HT SoftFunnelSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFunnelSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQSBlooms(on: root)
        addCQSStems(on: root)
        addCQSLeaves(on: root)
        addCQSBees(on: root)
        addCQSDew(on: root)
        addCQSGrass(on: root)
        addCQSButterfly(on: root)
        addCQSStone(on: root)
        addCQSSoil(on: root)
        addCQSCloth(on: root)
        addCQSBase(on: root)
        addCQSShadow(on: root)
        polishSoftFunnelSetMossCrestMaterials(on: root)
    }

    private static func addCQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFunnelSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQSStems(on root: SCNNode) {
        if root.childNode(withName: "htCQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFunnelSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFunnelSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQSBees(on root: SCNNode) {
        if root.childNode(withName: "htCQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFunnelSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQSDew(on root: SCNNode) {
        if root.childNode(withName: "htCQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFunnelSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFunnelSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFunnelSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQSStone(on root: SCNNode) {
        if root.childNode(withName: "htCQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFunnelSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFunnelSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFunnelSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQSBase(on root: SCNNode) {
        if root.childNode(withName: "htCQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFunnelSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFunnelSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFunnelSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
