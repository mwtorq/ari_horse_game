import SceneKit
import UIKit

/// Soft HT SoftEtchPrimerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEtchPrimerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPABlooms(on: root)
        addEPAStems(on: root)
        addEPALeaves(on: root)
        addEPABees(on: root)
        addEPADew(on: root)
        addEPAGrass(on: root)
        addEPAButterfly(on: root)
        addEPAStone(on: root)
        addEPASoil(on: root)
        addEPACloth(on: root)
        addEPABase(on: root)
        addEPAShadow(on: root)
        polishSoftEtchPrimerMossCrestMaterials(on: root)
    }

    private static func addEPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEtchPrimerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPAStems(on root: SCNNode) {
        if root.childNode(withName: "htEPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEtchPrimerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEtchPrimerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPABees(on root: SCNNode) {
        if root.childNode(withName: "htEPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEtchPrimerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPADew(on root: SCNNode) {
        if root.childNode(withName: "htEPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEtchPrimerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEtchPrimerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEtchPrimerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPAStone(on root: SCNNode) {
        if root.childNode(withName: "htEPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEtchPrimerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPASoil(on root: SCNNode) {
        if root.childNode(withName: "htEPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEtchPrimerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPACloth(on root: SCNNode) {
        if root.childNode(withName: "htEPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEtchPrimerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPABase(on root: SCNNode) {
        if root.childNode(withName: "htEPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEtchPrimerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEtchPrimerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEtchPrimerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
