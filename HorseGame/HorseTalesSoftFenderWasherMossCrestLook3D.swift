import SceneKit
import UIKit

/// Soft HT SoftFenderWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenderWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPUBlooms(on: root)
        addCPUStems(on: root)
        addCPULeaves(on: root)
        addCPUBees(on: root)
        addCPUDew(on: root)
        addCPUGrass(on: root)
        addCPUButterfly(on: root)
        addCPUStone(on: root)
        addCPUSoil(on: root)
        addCPUCloth(on: root)
        addCPUBase(on: root)
        addCPUShadow(on: root)
        polishSoftFenderWasherMossCrestMaterials(on: root)
    }

    private static func addCPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenderWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPUStems(on root: SCNNode) {
        if root.childNode(withName: "htCPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenderWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenderWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPUBees(on root: SCNNode) {
        if root.childNode(withName: "htCPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenderWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPUDew(on root: SCNNode) {
        if root.childNode(withName: "htCPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenderWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenderWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenderWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPUStone(on root: SCNNode) {
        if root.childNode(withName: "htCPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenderWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenderWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenderWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPUBase(on root: SCNNode) {
        if root.childNode(withName: "htCPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenderWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenderWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenderWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
