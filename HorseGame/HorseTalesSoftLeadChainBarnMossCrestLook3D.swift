import SceneKit
import UIKit

/// Soft HT SoftLeadChainBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadChainBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRIBlooms(on: root)
        addFRIStems(on: root)
        addFRILeaves(on: root)
        addFRIBees(on: root)
        addFRIDew(on: root)
        addFRIGrass(on: root)
        addFRIButterfly(on: root)
        addFRIStone(on: root)
        addFRISoil(on: root)
        addFRICloth(on: root)
        addFRIBase(on: root)
        addFRIShadow(on: root)
        polishSoftLeadChainBarnMossCrestMaterials(on: root)
    }

    private static func addFRIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadChainBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRIStems(on root: SCNNode) {
        if root.childNode(withName: "htFRIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadChainBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadChainBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRIBees(on root: SCNNode) {
        if root.childNode(withName: "htFRIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadChainBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRIDew(on root: SCNNode) {
        if root.childNode(withName: "htFRIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadChainBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadChainBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadChainBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRIStone(on root: SCNNode) {
        if root.childNode(withName: "htFRIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadChainBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRISoil(on root: SCNNode) {
        if root.childNode(withName: "htFRISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeadChainBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRICloth(on root: SCNNode) {
        if root.childNode(withName: "htFRICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeadChainBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRIBase(on root: SCNNode) {
        if root.childNode(withName: "htFRIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeadChainBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeadChainBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadChainBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
