import SceneKit
import UIKit

/// Soft HT SoftPodiumClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZRBlooms(on: root)
        addIZRStems(on: root)
        addIZRLeaves(on: root)
        addIZRBees(on: root)
        addIZRDew(on: root)
        addIZRGrass(on: root)
        addIZRButterfly(on: root)
        addIZRStone(on: root)
        addIZRSoil(on: root)
        addIZRCloth(on: root)
        addIZRBase(on: root)
        addIZRShadow(on: root)
        polishSoftPodiumClipBarnMossCrestMaterials(on: root)
    }

    private static func addIZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZRStems(on root: SCNNode) {
        if root.childNode(withName: "htIZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZRBees(on root: SCNNode) {
        if root.childNode(withName: "htIZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZRDew(on root: SCNNode) {
        if root.childNode(withName: "htIZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZRStone(on root: SCNNode) {
        if root.childNode(withName: "htIZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZRBase(on root: SCNNode) {
        if root.childNode(withName: "htIZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
