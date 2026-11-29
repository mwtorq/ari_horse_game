import SceneKit
import UIKit

/// Soft HT SoftBubblerHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBubblerHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNOBlooms(on: root)
        addDNOStems(on: root)
        addDNOLeaves(on: root)
        addDNOBees(on: root)
        addDNODew(on: root)
        addDNOGrass(on: root)
        addDNOButterfly(on: root)
        addDNOStone(on: root)
        addDNOSoil(on: root)
        addDNOCloth(on: root)
        addDNOBase(on: root)
        addDNOShadow(on: root)
        polishSoftBubblerHeadMossCrestMaterials(on: root)
    }

    private static func addDNOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBubblerHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNOStems(on root: SCNNode) {
        if root.childNode(withName: "htDNOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBubblerHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBubblerHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNOBees(on root: SCNNode) {
        if root.childNode(withName: "htDNOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBubblerHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNODew(on root: SCNNode) {
        if root.childNode(withName: "htDNODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBubblerHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBubblerHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBubblerHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNOStone(on root: SCNNode) {
        if root.childNode(withName: "htDNOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBubblerHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBubblerHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBubblerHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNOBase(on root: SCNNode) {
        if root.childNode(withName: "htDNOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBubblerHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBubblerHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBubblerHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
