import SceneKit
import UIKit

/// Soft HT SoftVetKitTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMIBlooms(on: root)
        addHMIStems(on: root)
        addHMILeaves(on: root)
        addHMIBees(on: root)
        addHMIDew(on: root)
        addHMIGrass(on: root)
        addHMIButterfly(on: root)
        addHMIStone(on: root)
        addHMISoil(on: root)
        addHMICloth(on: root)
        addHMIBase(on: root)
        addHMIShadow(on: root)
        polishSoftVetKitTowelMossCrestMaterials(on: root)
    }

    private static func addHMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMIStems(on root: SCNNode) {
        if root.childNode(withName: "htHMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMIBees(on root: SCNNode) {
        if root.childNode(withName: "htHMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMIDew(on root: SCNNode) {
        if root.childNode(withName: "htHMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMIStone(on root: SCNNode) {
        if root.childNode(withName: "htHMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMISoil(on root: SCNNode) {
        if root.childNode(withName: "htHMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMICloth(on root: SCNNode) {
        if root.childNode(withName: "htHMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMIBase(on root: SCNNode) {
        if root.childNode(withName: "htHMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
