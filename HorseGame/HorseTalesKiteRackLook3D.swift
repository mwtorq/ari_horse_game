import SceneKit
import UIKit

/// Soft HT KiteRack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesKiteRackLook3D {

    static func applyAll(on root: SCNNode) {
        addKiteFrame(on: root)
        addKiteBodies(on: root)
        addKiteTails(on: root)
        addKiteSpool(on: root)
        addKiteString(on: root)
        addKiteBows(on: root)
        addKiteBasket(on: root)
        addKitePegs(on: root)
        addKiteSign(on: root)
        addKiteRibbon(on: root)
        addKiteBase(on: root)
        addKiteShadow(on: root)
        polishKiteRackMaterials(on: root)
    }

    private static func addKiteFrame(on root: SCNNode) {
        if root.childNode(withName: "htKiteFrame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteFrame"
        let p = WorldCoords3D.place(.wildMeadow)
        let f = GeometryKit3D.kiteRackFrame()
        f.position = SCNVector3(p.x - 1.5, 0.8, p.z + 1.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addKiteBodies(on root: SCNNode) {
        if root.childNode(withName: "htKiteBodies", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteBodies"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let k = GeometryKit3D.kiteRackKite(index: i)
            k.position = SCNVector3(p.x - 1.5, 0.5 + Float(i) * 0.45, p.z + 1.7)
            k.eulerAngles.z = 0.1 * Float(i - 1)
            group.addChildNode(k)
        }
        root.addChildNode(group)
    }

    private static func addKiteTails(on root: SCNNode) {
        if root.childNode(withName: "htKiteTails", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteTails"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let t = GeometryKit3D.kiteRackTail(index: i)
            t.position = SCNVector3(p.x - 1.5, 0.2 + Float(i) * 0.45, p.z + 1.9)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addKiteSpool(on root: SCNNode) {
        if root.childNode(withName: "htKiteSpool", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteSpool"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.kiteRackSpool()
        s.position = SCNVector3(p.x - 1.0, 0.3, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addKiteString(on root: SCNNode) {
        if root.childNode(withName: "htKiteString", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteString"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.kiteRackString()
        s.position = SCNVector3(p.x - 1.2, 0.6, p.z + 1.6)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addKiteBows(on root: SCNNode) {
        if root.childNode(withName: "htKiteBows", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteBows"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let b = GeometryKit3D.kiteRackBow(index: i)
            b.position = SCNVector3(p.x - 1.4, 0.15 + Float(i) * 0.15, p.z + 2.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addKiteBasket(on root: SCNNode) {
        if root.childNode(withName: "htKiteBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteBasket"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.kiteRackBasket()
        b.position = SCNVector3(p.x - 2.1, 0.12, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addKitePegs(on root: SCNNode) {
        if root.childNode(withName: "htKitePegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKitePegs"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let peg = GeometryKit3D.kiteRackPeg(index: i)
            peg.position = SCNVector3(p.x - 1.5, 0.5 + Float(i) * 0.45, p.z + 1.55)
            group.addChildNode(peg)
        }
        root.addChildNode(group)
    }

    private static func addKiteSign(on root: SCNNode) {
        if root.childNode(withName: "htKiteSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteSign"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.kiteRackSign()
        s.position = SCNVector3(p.x - 1.5, 1.7, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addKiteRibbon(on root: SCNNode) {
        if root.childNode(withName: "htKiteRibbon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteRibbon"
        let p = WorldCoords3D.place(.wildMeadow)
        let r = GeometryKit3D.kiteRackRibbon()
        r.position = SCNVector3(p.x - 1.5, 1.55, p.z + 1.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addKiteBase(on root: SCNNode) {
        if root.childNode(withName: "htKiteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.kiteRackBase()
        b.position = SCNVector3(p.x - 1.5, 0.01, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addKiteShadow(on root: SCNNode) {
        if root.childNode(withName: "htKiteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiteShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.kiteRackShadow()
        sh.position = SCNVector3(p.x - 1.5, 0.005, p.z + 1.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishKiteRackMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
