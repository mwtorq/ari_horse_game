import SceneKit
import UIKit

/// Soft HT SoftBarnDutchDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnDutchDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOIBlooms(on: root)
        addGOIStems(on: root)
        addGOILeaves(on: root)
        addGOIBees(on: root)
        addGOIDew(on: root)
        addGOIGrass(on: root)
        addGOIButterfly(on: root)
        addGOIStone(on: root)
        addGOISoil(on: root)
        addGOICloth(on: root)
        addGOIBase(on: root)
        addGOIShadow(on: root)
        polishSoftBarnDutchDoorMossCrestMaterials(on: root)
    }

    private static func addGOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnDutchDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOIStems(on root: SCNNode) {
        if root.childNode(withName: "htGOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnDutchDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnDutchDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOIBees(on root: SCNNode) {
        if root.childNode(withName: "htGOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnDutchDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOIDew(on root: SCNNode) {
        if root.childNode(withName: "htGOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnDutchDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnDutchDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnDutchDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOIStone(on root: SCNNode) {
        if root.childNode(withName: "htGOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnDutchDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOISoil(on root: SCNNode) {
        if root.childNode(withName: "htGOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnDutchDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOICloth(on root: SCNNode) {
        if root.childNode(withName: "htGOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnDutchDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOIBase(on root: SCNNode) {
        if root.childNode(withName: "htGOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnDutchDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnDutchDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnDutchDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
