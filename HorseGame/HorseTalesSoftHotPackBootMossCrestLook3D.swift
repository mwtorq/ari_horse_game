import SceneKit
import UIKit

/// Soft HT SoftHotPackBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHotPackBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCICBlooms(on: root)
        addCICStems(on: root)
        addCICLeaves(on: root)
        addCICBees(on: root)
        addCICDew(on: root)
        addCICGrass(on: root)
        addCICButterfly(on: root)
        addCICStone(on: root)
        addCICSoil(on: root)
        addCICCloth(on: root)
        addCICBase(on: root)
        addCICShadow(on: root)
        polishSoftHotPackBootMossCrestMaterials(on: root)
    }

    private static func addCICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHotPackBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCICStems(on root: SCNNode) {
        if root.childNode(withName: "htCICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHotPackBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHotPackBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCICBees(on root: SCNNode) {
        if root.childNode(withName: "htCICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHotPackBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCICDew(on root: SCNNode) {
        if root.childNode(withName: "htCICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHotPackBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCICGrass(on root: SCNNode) {
        if root.childNode(withName: "htCICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHotPackBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHotPackBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCICStone(on root: SCNNode) {
        if root.childNode(withName: "htCICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHotPackBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCICSoil(on root: SCNNode) {
        if root.childNode(withName: "htCICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHotPackBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCICCloth(on root: SCNNode) {
        if root.childNode(withName: "htCICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHotPackBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCICBase(on root: SCNNode) {
        if root.childNode(withName: "htCICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHotPackBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCICShadow(on root: SCNNode) {
        if root.childNode(withName: "htCICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCICShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHotPackBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHotPackBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
