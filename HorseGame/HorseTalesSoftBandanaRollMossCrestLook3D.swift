import SceneKit
import UIKit

/// Soft HT SoftBandanaRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandanaRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTIBlooms(on: root)
        addDTIStems(on: root)
        addDTILeaves(on: root)
        addDTIBees(on: root)
        addDTIDew(on: root)
        addDTIGrass(on: root)
        addDTIButterfly(on: root)
        addDTIStone(on: root)
        addDTISoil(on: root)
        addDTICloth(on: root)
        addDTIBase(on: root)
        addDTIShadow(on: root)
        polishSoftBandanaRollMossCrestMaterials(on: root)
    }

    private static func addDTIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandanaRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTIStems(on root: SCNNode) {
        if root.childNode(withName: "htDTIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandanaRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandanaRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTIBees(on root: SCNNode) {
        if root.childNode(withName: "htDTIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandanaRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTIDew(on root: SCNNode) {
        if root.childNode(withName: "htDTIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandanaRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandanaRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandanaRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTIStone(on root: SCNNode) {
        if root.childNode(withName: "htDTIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandanaRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTISoil(on root: SCNNode) {
        if root.childNode(withName: "htDTISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandanaRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTICloth(on root: SCNNode) {
        if root.childNode(withName: "htDTICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandanaRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTIBase(on root: SCNNode) {
        if root.childNode(withName: "htDTIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandanaRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandanaRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandanaRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
