import SceneKit
import UIKit

/// Soft HT SoftAnaheimCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnaheimCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAnjBlooms(on: root)
        addAnjStems(on: root)
        addAnjLeaves(on: root)
        addAnjBees(on: root)
        addAnjDew(on: root)
        addAnjGrass(on: root)
        addAnjButterfly(on: root)
        addAnjStone(on: root)
        addAnjSoil(on: root)
        addAnjCloth(on: root)
        addAnjBase(on: root)
        addAnjShadow(on: root)
        polishSoftAnaheimCrestMaterials(on: root)
    }

    private static func addAnjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAnjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnaheimCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnjStems(on root: SCNNode) {
        if root.childNode(withName: "htAnjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnaheimCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAnjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnaheimCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAnjBees(on root: SCNNode) {
        if root.childNode(withName: "htAnjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnaheimCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnjDew(on root: SCNNode) {
        if root.childNode(withName: "htAnjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnaheimCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAnjGrass(on root: SCNNode) {
        if root.childNode(withName: "htAnjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnaheimCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAnjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAnjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnaheimCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnjStone(on root: SCNNode) {
        if root.childNode(withName: "htAnjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnaheimCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnjSoil(on root: SCNNode) {
        if root.childNode(withName: "htAnjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnaheimCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnjCloth(on root: SCNNode) {
        if root.childNode(withName: "htAnjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnaheimCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnjBase(on root: SCNNode) {
        if root.childNode(withName: "htAnjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnaheimCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnjShadow(on root: SCNNode) {
        if root.childNode(withName: "htAnjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnaheimCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnaheimCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
