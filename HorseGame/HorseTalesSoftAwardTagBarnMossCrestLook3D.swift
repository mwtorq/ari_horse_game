import SceneKit
import UIKit

/// Soft HT SoftAwardTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAIBlooms(on: root)
        addJAIStems(on: root)
        addJAILeaves(on: root)
        addJAIBees(on: root)
        addJAIDew(on: root)
        addJAIGrass(on: root)
        addJAIButterfly(on: root)
        addJAIStone(on: root)
        addJAISoil(on: root)
        addJAICloth(on: root)
        addJAIBase(on: root)
        addJAIShadow(on: root)
        polishSoftAwardTagBarnMossCrestMaterials(on: root)
    }

    private static func addJAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAIStems(on root: SCNNode) {
        if root.childNode(withName: "htJAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAIBees(on root: SCNNode) {
        if root.childNode(withName: "htJAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAIDew(on root: SCNNode) {
        if root.childNode(withName: "htJAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAIStone(on root: SCNNode) {
        if root.childNode(withName: "htJAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAISoil(on root: SCNNode) {
        if root.childNode(withName: "htJAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAICloth(on root: SCNNode) {
        if root.childNode(withName: "htJAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAIBase(on root: SCNNode) {
        if root.childNode(withName: "htJAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
