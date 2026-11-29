import SceneKit
import UIKit

/// Soft HT SoftYearlingHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYearlingHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZEBlooms(on: root)
        addFZEStems(on: root)
        addFZELeaves(on: root)
        addFZEBees(on: root)
        addFZEDew(on: root)
        addFZEGrass(on: root)
        addFZEButterfly(on: root)
        addFZEStone(on: root)
        addFZESoil(on: root)
        addFZECloth(on: root)
        addFZEBase(on: root)
        addFZEShadow(on: root)
        polishSoftYearlingHalterMossCrestMaterials(on: root)
    }

    private static func addFZEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softYearlingHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZEStems(on root: SCNNode) {
        if root.childNode(withName: "htFZEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softYearlingHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softYearlingHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZEBees(on root: SCNNode) {
        if root.childNode(withName: "htFZEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softYearlingHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZEDew(on root: SCNNode) {
        if root.childNode(withName: "htFZEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softYearlingHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softYearlingHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softYearlingHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZEStone(on root: SCNNode) {
        if root.childNode(withName: "htFZEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softYearlingHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZESoil(on root: SCNNode) {
        if root.childNode(withName: "htFZESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYearlingHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZECloth(on root: SCNNode) {
        if root.childNode(withName: "htFZECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYearlingHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZEBase(on root: SCNNode) {
        if root.childNode(withName: "htFZEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYearlingHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYearlingHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYearlingHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
