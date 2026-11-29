import SceneKit
import UIKit

/// Soft HT SoftCarburetorKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarburetorKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRIBlooms(on: root)
        addCRIStems(on: root)
        addCRILeaves(on: root)
        addCRIBees(on: root)
        addCRIDew(on: root)
        addCRIGrass(on: root)
        addCRIButterfly(on: root)
        addCRIStone(on: root)
        addCRISoil(on: root)
        addCRICloth(on: root)
        addCRIBase(on: root)
        addCRIShadow(on: root)
        polishSoftCarburetorKitMossCrestMaterials(on: root)
    }

    private static func addCRIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarburetorKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRIStems(on root: SCNNode) {
        if root.childNode(withName: "htCRIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarburetorKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarburetorKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRIBees(on root: SCNNode) {
        if root.childNode(withName: "htCRIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarburetorKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRIDew(on root: SCNNode) {
        if root.childNode(withName: "htCRIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarburetorKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarburetorKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarburetorKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRIStone(on root: SCNNode) {
        if root.childNode(withName: "htCRIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarburetorKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRISoil(on root: SCNNode) {
        if root.childNode(withName: "htCRISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarburetorKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRICloth(on root: SCNNode) {
        if root.childNode(withName: "htCRICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarburetorKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRIBase(on root: SCNNode) {
        if root.childNode(withName: "htCRIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarburetorKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarburetorKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarburetorKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
