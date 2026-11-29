import SceneKit
import UIKit

/// Soft HT SoftWindshieldUrethaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindshieldUrethaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESIBlooms(on: root)
        addESIStems(on: root)
        addESILeaves(on: root)
        addESIBees(on: root)
        addESIDew(on: root)
        addESIGrass(on: root)
        addESIButterfly(on: root)
        addESIStone(on: root)
        addESISoil(on: root)
        addESICloth(on: root)
        addESIBase(on: root)
        addESIShadow(on: root)
        polishSoftWindshieldUrethaneMossCrestMaterials(on: root)
    }

    private static func addESIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindshieldUrethaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESIStems(on root: SCNNode) {
        if root.childNode(withName: "htESIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindshieldUrethaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESILeaves(on root: SCNNode) {
        if root.childNode(withName: "htESILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindshieldUrethaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESIBees(on root: SCNNode) {
        if root.childNode(withName: "htESIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindshieldUrethaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESIDew(on root: SCNNode) {
        if root.childNode(withName: "htESIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindshieldUrethaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESIGrass(on root: SCNNode) {
        if root.childNode(withName: "htESIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindshieldUrethaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindshieldUrethaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESIStone(on root: SCNNode) {
        if root.childNode(withName: "htESIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindshieldUrethaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESISoil(on root: SCNNode) {
        if root.childNode(withName: "htESISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWindshieldUrethaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESICloth(on root: SCNNode) {
        if root.childNode(withName: "htESICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWindshieldUrethaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESIBase(on root: SCNNode) {
        if root.childNode(withName: "htESIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWindshieldUrethaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESIShadow(on root: SCNNode) {
        if root.childNode(withName: "htESIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWindshieldUrethaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindshieldUrethaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
