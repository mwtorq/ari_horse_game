import SceneKit
import UIKit

/// Soft HT MarketAwning accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMarketAwningLook3D {

    static func applyAll(on root: SCNNode) {
        addAwningCanopy(on: root)
        addAwningPoles(on: root)
        addAwningCounter(on: root)
        addAwningCrates(on: root)
        addAwningProduce(on: root)
        addAwningSign(on: root)
        addAwningBasket(on: root)
        addAwningScale(on: root)
        addAwningCloth(on: root)
        addAwningLantern(on: root)
        addAwningBase(on: root)
        addAwningShadow(on: root)
        polishMarketAwningMaterials(on: root)
    }

    private static func addAwningCanopy(on root: SCNNode) {
        if root.childNode(withName: "htAwningCanopy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningCanopy"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.marketAwningCanopy()
        c.position = SCNVector3(p.x + 1.5, 1.4, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addAwningPoles(on root: SCNNode) {
        if root.childNode(withName: "htAwningPoles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningPoles"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let pole = GeometryKit3D.marketAwningPole(index: i)
            pole.position = SCNVector3(p.x + 0.7 + Float(i % 2) * 1.6, 0.75, p.z - 0.5 + Float(i / 2) * 1.0)
            group.addChildNode(pole)
        }
        root.addChildNode(group)
    }

    private static func addAwningCounter(on root: SCNNode) {
        if root.childNode(withName: "htAwningCounter", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningCounter"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.marketAwningCounter()
        c.position = SCNVector3(p.x + 1.5, 0.35, p.z - 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addAwningCrates(on root: SCNNode) {
        if root.childNode(withName: "htAwningCrates", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningCrates"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let cr = GeometryKit3D.marketAwningCrate(index: i)
            cr.position = SCNVector3(p.x + 1.0 + Float(i) * 0.4, 0.15, p.z)
            group.addChildNode(cr)
        }
        root.addChildNode(group)
    }

    private static func addAwningProduce(on root: SCNNode) {
        if root.childNode(withName: "htAwningProduce", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningProduce"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<8 {
            let pr = GeometryKit3D.marketAwningProduce(index: i)
            pr.position = SCNVector3(p.x + 1.1 + Float(i % 4) * 0.2, 0.75, p.z - 0.35 + Float(i / 4) * 0.15)
            group.addChildNode(pr)
        }
        root.addChildNode(group)
    }

    private static func addAwningSign(on root: SCNNode) {
        if root.childNode(withName: "htAwningSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningSign"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.marketAwningSign()
        s.position = SCNVector3(p.x + 1.5, 1.55, p.z - 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addAwningBasket(on root: SCNNode) {
        if root.childNode(withName: "htAwningBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningBasket"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.marketAwningBasket()
        b.position = SCNVector3(p.x + 2.2, 0.15, p.z - 0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addAwningScale(on root: SCNNode) {
        if root.childNode(withName: "htAwningScale", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningScale"
        let p = WorldCoords3D.place(.townPlaza)
        let sc = GeometryKit3D.marketAwningScale()
        sc.position = SCNVector3(p.x + 1.8, 0.75, p.z - 0.35)
        group.addChildNode(sc)
        root.addChildNode(group)
    }

    private static func addAwningCloth(on root: SCNNode) {
        if root.childNode(withName: "htAwningCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningCloth"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.marketAwningCloth()
        c.position = SCNVector3(p.x + 1.3, 0.72, p.z - 0.25)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addAwningLantern(on root: SCNNode) {
        if root.childNode(withName: "htAwningLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningLantern"
        let p = WorldCoords3D.place(.townPlaza)
        let l = GeometryKit3D.marketAwningLantern()
        l.position = SCNVector3(p.x + 0.9, 1.2, p.z - 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addAwningBase(on root: SCNNode) {
        if root.childNode(withName: "htAwningBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningBase"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.marketAwningBase()
        b.position = SCNVector3(p.x + 1.5, 0.02, p.z)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addAwningShadow(on root: SCNNode) {
        if root.childNode(withName: "htAwningShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwningShadow"
        let p = WorldCoords3D.place(.townPlaza)
        let sh = GeometryKit3D.marketAwningShadow()
        sh.position = SCNVector3(p.x + 1.5, 0.005, p.z)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishMarketAwningMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
