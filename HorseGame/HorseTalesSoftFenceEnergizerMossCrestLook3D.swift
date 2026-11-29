import SceneKit
import UIKit

/// Soft HT SoftFenceEnergizerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceEnergizerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXMBlooms(on: root)
        addFXMStems(on: root)
        addFXMLeaves(on: root)
        addFXMBees(on: root)
        addFXMDew(on: root)
        addFXMGrass(on: root)
        addFXMButterfly(on: root)
        addFXMStone(on: root)
        addFXMSoil(on: root)
        addFXMCloth(on: root)
        addFXMBase(on: root)
        addFXMShadow(on: root)
        polishSoftFenceEnergizerMossCrestMaterials(on: root)
    }

    private static func addFXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceEnergizerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXMStems(on root: SCNNode) {
        if root.childNode(withName: "htFXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceEnergizerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceEnergizerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXMBees(on root: SCNNode) {
        if root.childNode(withName: "htFXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceEnergizerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXMDew(on root: SCNNode) {
        if root.childNode(withName: "htFXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceEnergizerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceEnergizerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceEnergizerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXMStone(on root: SCNNode) {
        if root.childNode(withName: "htFXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceEnergizerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceEnergizerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceEnergizerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXMBase(on root: SCNNode) {
        if root.childNode(withName: "htFXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceEnergizerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceEnergizerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceEnergizerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
