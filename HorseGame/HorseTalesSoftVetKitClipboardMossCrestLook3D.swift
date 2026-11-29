import SceneKit
import UIKit

/// Soft HT SoftVetKitClipboardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitClipboardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMCBlooms(on: root)
        addHMCStems(on: root)
        addHMCLeaves(on: root)
        addHMCBees(on: root)
        addHMCDew(on: root)
        addHMCGrass(on: root)
        addHMCButterfly(on: root)
        addHMCStone(on: root)
        addHMCSoil(on: root)
        addHMCCloth(on: root)
        addHMCBase(on: root)
        addHMCShadow(on: root)
        polishSoftVetKitClipboardMossCrestMaterials(on: root)
    }

    private static func addHMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitClipboardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMCStems(on root: SCNNode) {
        if root.childNode(withName: "htHMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitClipboardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitClipboardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMCBees(on root: SCNNode) {
        if root.childNode(withName: "htHMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitClipboardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMCDew(on root: SCNNode) {
        if root.childNode(withName: "htHMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitClipboardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitClipboardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitClipboardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMCStone(on root: SCNNode) {
        if root.childNode(withName: "htHMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitClipboardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitClipboardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitClipboardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMCBase(on root: SCNNode) {
        if root.childNode(withName: "htHMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitClipboardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitClipboardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitClipboardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
