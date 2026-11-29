import SceneKit
import UIKit

/// Soft HT SoftKregClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKregClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFMBlooms(on: root)
        addDFMStems(on: root)
        addDFMLeaves(on: root)
        addDFMBees(on: root)
        addDFMDew(on: root)
        addDFMGrass(on: root)
        addDFMButterfly(on: root)
        addDFMStone(on: root)
        addDFMSoil(on: root)
        addDFMCloth(on: root)
        addDFMBase(on: root)
        addDFMShadow(on: root)
        polishSoftKregClampMossCrestMaterials(on: root)
    }

    private static func addDFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKregClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFMStems(on root: SCNNode) {
        if root.childNode(withName: "htDFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKregClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKregClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFMBees(on root: SCNNode) {
        if root.childNode(withName: "htDFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKregClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFMDew(on root: SCNNode) {
        if root.childNode(withName: "htDFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKregClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKregClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKregClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFMStone(on root: SCNNode) {
        if root.childNode(withName: "htDFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKregClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKregClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKregClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFMBase(on root: SCNNode) {
        if root.childNode(withName: "htDFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKregClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKregClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKregClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
