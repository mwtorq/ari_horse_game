import SceneKit
import UIKit

/// Soft HT SoftHornetTrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHornetTrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGNBlooms(on: root)
        addBGNStems(on: root)
        addBGNLeaves(on: root)
        addBGNBees(on: root)
        addBGNDew(on: root)
        addBGNGrass(on: root)
        addBGNButterfly(on: root)
        addBGNStone(on: root)
        addBGNSoil(on: root)
        addBGNCloth(on: root)
        addBGNBase(on: root)
        addBGNShadow(on: root)
        polishSoftHornetTrapMossCrestMaterials(on: root)
    }

    private static func addBGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHornetTrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGNStems(on root: SCNNode) {
        if root.childNode(withName: "htBGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHornetTrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHornetTrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGNBees(on root: SCNNode) {
        if root.childNode(withName: "htBGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHornetTrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGNDew(on root: SCNNode) {
        if root.childNode(withName: "htBGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHornetTrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHornetTrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHornetTrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGNStone(on root: SCNNode) {
        if root.childNode(withName: "htBGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHornetTrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHornetTrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHornetTrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGNBase(on root: SCNNode) {
        if root.childNode(withName: "htBGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHornetTrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGNShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHornetTrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHornetTrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
