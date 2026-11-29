import SceneKit
import UIKit

/// Soft HT SoftBannerPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUSBlooms(on: root)
        addIUSStems(on: root)
        addIUSLeaves(on: root)
        addIUSBees(on: root)
        addIUSDew(on: root)
        addIUSGrass(on: root)
        addIUSButterfly(on: root)
        addIUSStone(on: root)
        addIUSSoil(on: root)
        addIUSCloth(on: root)
        addIUSBase(on: root)
        addIUSShadow(on: root)
        polishSoftBannerPressMossCrestMaterials(on: root)
    }

    private static func addIUSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUSStems(on root: SCNNode) {
        if root.childNode(withName: "htIUSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUSBees(on root: SCNNode) {
        if root.childNode(withName: "htIUSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUSDew(on root: SCNNode) {
        if root.childNode(withName: "htIUSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUSStone(on root: SCNNode) {
        if root.childNode(withName: "htIUSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUSBase(on root: SCNNode) {
        if root.childNode(withName: "htIUSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
