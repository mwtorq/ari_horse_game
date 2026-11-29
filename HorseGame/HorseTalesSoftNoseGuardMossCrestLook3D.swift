import SceneKit
import UIKit

/// Soft HT SoftNoseGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNoseGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUOBlooms(on: root)
        addBUOStems(on: root)
        addBUOLeaves(on: root)
        addBUOBees(on: root)
        addBUODew(on: root)
        addBUOGrass(on: root)
        addBUOButterfly(on: root)
        addBUOStone(on: root)
        addBUOSoil(on: root)
        addBUOCloth(on: root)
        addBUOBase(on: root)
        addBUOShadow(on: root)
        polishSoftNoseGuardMossCrestMaterials(on: root)
    }

    private static func addBUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNoseGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUOStems(on root: SCNNode) {
        if root.childNode(withName: "htBUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNoseGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNoseGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUOBees(on root: SCNNode) {
        if root.childNode(withName: "htBUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNoseGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUODew(on root: SCNNode) {
        if root.childNode(withName: "htBUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNoseGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNoseGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNoseGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUOStone(on root: SCNNode) {
        if root.childNode(withName: "htBUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNoseGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNoseGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNoseGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUOBase(on root: SCNNode) {
        if root.childNode(withName: "htBUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNoseGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNoseGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNoseGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
