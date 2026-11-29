import SceneKit
import UIKit

/// Soft HT SoftStockPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStockPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLEBlooms(on: root)
        addFLEStems(on: root)
        addFLELeaves(on: root)
        addFLEBees(on: root)
        addFLEDew(on: root)
        addFLEGrass(on: root)
        addFLEButterfly(on: root)
        addFLEStone(on: root)
        addFLESoil(on: root)
        addFLECloth(on: root)
        addFLEBase(on: root)
        addFLEShadow(on: root)
        polishSoftStockPinBarnMossCrestMaterials(on: root)
    }

    private static func addFLEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStockPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLEStems(on root: SCNNode) {
        if root.childNode(withName: "htFLEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStockPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStockPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLEBees(on root: SCNNode) {
        if root.childNode(withName: "htFLEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStockPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLEDew(on root: SCNNode) {
        if root.childNode(withName: "htFLEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStockPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStockPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStockPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLEStone(on root: SCNNode) {
        if root.childNode(withName: "htFLEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStockPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLESoil(on root: SCNNode) {
        if root.childNode(withName: "htFLESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStockPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLECloth(on root: SCNNode) {
        if root.childNode(withName: "htFLECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStockPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLEBase(on root: SCNNode) {
        if root.childNode(withName: "htFLEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStockPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStockPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStockPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
