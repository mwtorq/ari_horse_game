import SceneKit
import UIKit

/// Soft HT BannerBunting accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBannerBuntingLook3D {

    static func applyAll(on root: SCNNode) {
        addBuntingPoles(on: root)
        addBuntingString(on: root)
        addBuntingFlags(on: root)
        addBuntingRibbon(on: root)
        addBuntingBow(on: root)
        addBuntingStake(on: root)
        addBuntingLantern(on: root)
        addBuntingConfetti(on: root)
        addBuntingBall(on: root)
        addBuntingWreath(on: root)
        addBuntingBase(on: root)
        addBuntingShadow(on: root)
        polishBannerBuntingMaterials(on: root)
    }

    private static func addBuntingPoles(on root: SCNNode) {
        if root.childNode(withName: "htBuntingPoles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingPoles"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<2 {
            let pole = GeometryKit3D.bannerBuntingPole(index: i)
            pole.position = SCNVector3(p.x + Float(i) * 3.0 - 1.5, 1.0, p.z + 0.5)
            group.addChildNode(pole)
        }
        root.addChildNode(group)
    }

    private static func addBuntingString(on root: SCNNode) {
        if root.childNode(withName: "htBuntingString", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingString"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.bannerBuntingString()
        s.position = SCNVector3(p.x, 1.85, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBuntingFlags(on root: SCNNode) {
        if root.childNode(withName: "htBuntingFlags", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingFlags"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<8 {
            let f = GeometryKit3D.bannerBuntingFlag(index: i)
            f.position = SCNVector3(p.x - 1.4 + Float(i) * 0.4, 1.65, p.z + 0.5)
            f.eulerAngles.z = Float(i % 2) * 0.1 - 0.05
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addBuntingRibbon(on root: SCNNode) {
        if root.childNode(withName: "htBuntingRibbon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingRibbon"
        let p = WorldCoords3D.place(.townPlaza)
        let r = GeometryKit3D.bannerBuntingRibbon()
        r.position = SCNVector3(p.x, 1.9, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addBuntingBow(on root: SCNNode) {
        if root.childNode(withName: "htBuntingBow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingBow"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.bannerBuntingBow()
        b.position = SCNVector3(p.x - 1.5, 1.9, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBuntingStake(on root: SCNNode) {
        if root.childNode(withName: "htBuntingStake", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingStake"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.bannerBuntingStake()
        s.position = SCNVector3(p.x + 1.5, 0.15, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBuntingLantern(on root: SCNNode) {
        if root.childNode(withName: "htBuntingLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingLantern"
        let p = WorldCoords3D.place(.townPlaza)
        let l = GeometryKit3D.bannerBuntingLantern()
        l.position = SCNVector3(p.x - 1.5, 1.5, p.z + 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addBuntingConfetti(on root: SCNNode) {
        if root.childNode(withName: "htBuntingConfetti", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingConfetti"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<5 {
            let c = GeometryKit3D.bannerBuntingConfetti(index: i)
            c.position = SCNVector3(p.x + Float(i) * 0.3 - 0.6, 1.2 + Float(i % 2) * 0.15, p.z + 0.6)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addBuntingBall(on root: SCNNode) {
        if root.childNode(withName: "htBuntingBall", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingBall"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.bannerBuntingBall()
        b.position = SCNVector3(p.x + 0.5, 1.75, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBuntingWreath(on root: SCNNode) {
        if root.childNode(withName: "htBuntingWreath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingWreath"
        let p = WorldCoords3D.place(.townPlaza)
        let w = GeometryKit3D.bannerBuntingWreath()
        w.position = SCNVector3(p.x + 1.5, 1.5, p.z + 0.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addBuntingBase(on root: SCNNode) {
        if root.childNode(withName: "htBuntingBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingBase"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.bannerBuntingBase()
        b.position = SCNVector3(p.x, 0.02, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBuntingShadow(on root: SCNNode) {
        if root.childNode(withName: "htBuntingShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuntingShadow"
        let p = WorldCoords3D.place(.townPlaza)
        let sh = GeometryKit3D.bannerBuntingShadow()
        sh.position = SCNVector3(p.x, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishBannerBuntingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
