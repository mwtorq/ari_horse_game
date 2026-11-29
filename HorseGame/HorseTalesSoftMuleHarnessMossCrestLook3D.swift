import SceneKit
import UIKit

/// Soft HT SoftMuleHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMuleHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZEBlooms(on: root)
        addBZEStems(on: root)
        addBZELeaves(on: root)
        addBZEBees(on: root)
        addBZEDew(on: root)
        addBZEGrass(on: root)
        addBZEButterfly(on: root)
        addBZEStone(on: root)
        addBZESoil(on: root)
        addBZECloth(on: root)
        addBZEBase(on: root)
        addBZEShadow(on: root)
        polishSoftMuleHarnessMossCrestMaterials(on: root)
    }

    private static func addBZEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMuleHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZEStems(on root: SCNNode) {
        if root.childNode(withName: "htBZEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMuleHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMuleHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZEBees(on root: SCNNode) {
        if root.childNode(withName: "htBZEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMuleHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZEDew(on root: SCNNode) {
        if root.childNode(withName: "htBZEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMuleHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMuleHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMuleHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZEStone(on root: SCNNode) {
        if root.childNode(withName: "htBZEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMuleHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZESoil(on root: SCNNode) {
        if root.childNode(withName: "htBZESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMuleHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZECloth(on root: SCNNode) {
        if root.childNode(withName: "htBZECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMuleHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZEBase(on root: SCNNode) {
        if root.childNode(withName: "htBZEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMuleHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMuleHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMuleHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
