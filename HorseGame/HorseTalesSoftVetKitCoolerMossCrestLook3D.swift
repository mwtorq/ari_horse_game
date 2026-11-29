import SceneKit
import UIKit

/// Soft HT SoftVetKitCoolerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitCoolerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMGBlooms(on: root)
        addHMGStems(on: root)
        addHMGLeaves(on: root)
        addHMGBees(on: root)
        addHMGDew(on: root)
        addHMGGrass(on: root)
        addHMGButterfly(on: root)
        addHMGStone(on: root)
        addHMGSoil(on: root)
        addHMGCloth(on: root)
        addHMGBase(on: root)
        addHMGShadow(on: root)
        polishSoftVetKitCoolerMossCrestMaterials(on: root)
    }

    private static func addHMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitCoolerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMGStems(on root: SCNNode) {
        if root.childNode(withName: "htHMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitCoolerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitCoolerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMGBees(on root: SCNNode) {
        if root.childNode(withName: "htHMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitCoolerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMGDew(on root: SCNNode) {
        if root.childNode(withName: "htHMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitCoolerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitCoolerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitCoolerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMGStone(on root: SCNNode) {
        if root.childNode(withName: "htHMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitCoolerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitCoolerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitCoolerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMGBase(on root: SCNNode) {
        if root.childNode(withName: "htHMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitCoolerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitCoolerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitCoolerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
