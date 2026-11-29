import SceneKit
import UIKit

/// Soft HT SoftFaceBrushBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaceBrushBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFMBlooms(on: root)
        addFFMStems(on: root)
        addFFMLeaves(on: root)
        addFFMBees(on: root)
        addFFMDew(on: root)
        addFFMGrass(on: root)
        addFFMButterfly(on: root)
        addFFMStone(on: root)
        addFFMSoil(on: root)
        addFFMCloth(on: root)
        addFFMBase(on: root)
        addFFMShadow(on: root)
        polishSoftFaceBrushBarnMossCrestMaterials(on: root)
    }

    private static func addFFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaceBrushBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFMStems(on root: SCNNode) {
        if root.childNode(withName: "htFFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaceBrushBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaceBrushBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFMBees(on root: SCNNode) {
        if root.childNode(withName: "htFFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaceBrushBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFMDew(on root: SCNNode) {
        if root.childNode(withName: "htFFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaceBrushBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaceBrushBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaceBrushBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFMStone(on root: SCNNode) {
        if root.childNode(withName: "htFFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaceBrushBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceBrushBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceBrushBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFMBase(on root: SCNNode) {
        if root.childNode(withName: "htFFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceBrushBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceBrushBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaceBrushBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
