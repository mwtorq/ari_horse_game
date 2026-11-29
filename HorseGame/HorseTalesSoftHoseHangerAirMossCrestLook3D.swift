import SceneKit
import UIKit

/// Soft HT SoftHoseHangerAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseHangerAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOCBlooms(on: root)
        addEOCStems(on: root)
        addEOCLeaves(on: root)
        addEOCBees(on: root)
        addEOCDew(on: root)
        addEOCGrass(on: root)
        addEOCButterfly(on: root)
        addEOCStone(on: root)
        addEOCSoil(on: root)
        addEOCCloth(on: root)
        addEOCBase(on: root)
        addEOCShadow(on: root)
        polishSoftHoseHangerAirMossCrestMaterials(on: root)
    }

    private static func addEOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseHangerAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOCStems(on root: SCNNode) {
        if root.childNode(withName: "htEOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseHangerAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseHangerAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOCBees(on root: SCNNode) {
        if root.childNode(withName: "htEOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseHangerAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOCDew(on root: SCNNode) {
        if root.childNode(withName: "htEOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseHangerAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseHangerAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseHangerAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOCStone(on root: SCNNode) {
        if root.childNode(withName: "htEOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseHangerAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoseHangerAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoseHangerAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOCBase(on root: SCNNode) {
        if root.childNode(withName: "htEOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoseHangerAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoseHangerAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseHangerAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
