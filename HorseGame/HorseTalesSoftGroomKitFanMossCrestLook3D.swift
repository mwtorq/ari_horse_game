import SceneKit
import UIKit

/// Soft HT SoftGroomKitFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLEBlooms(on: root)
        addHLEStems(on: root)
        addHLELeaves(on: root)
        addHLEBees(on: root)
        addHLEDew(on: root)
        addHLEGrass(on: root)
        addHLEButterfly(on: root)
        addHLEStone(on: root)
        addHLESoil(on: root)
        addHLECloth(on: root)
        addHLEBase(on: root)
        addHLEShadow(on: root)
        polishSoftGroomKitFanMossCrestMaterials(on: root)
    }

    private static func addHLEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLEStems(on root: SCNNode) {
        if root.childNode(withName: "htHLEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLEBees(on root: SCNNode) {
        if root.childNode(withName: "htHLEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLEDew(on root: SCNNode) {
        if root.childNode(withName: "htHLEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLEStone(on root: SCNNode) {
        if root.childNode(withName: "htHLEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLESoil(on root: SCNNode) {
        if root.childNode(withName: "htHLESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLECloth(on root: SCNNode) {
        if root.childNode(withName: "htHLECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLEBase(on root: SCNNode) {
        if root.childNode(withName: "htHLEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
