import SceneKit
import UIKit

/// Soft HT SoftHipStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHipStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXYBlooms(on: root)
        addBXYStems(on: root)
        addBXYLeaves(on: root)
        addBXYBees(on: root)
        addBXYDew(on: root)
        addBXYGrass(on: root)
        addBXYButterfly(on: root)
        addBXYStone(on: root)
        addBXYSoil(on: root)
        addBXYCloth(on: root)
        addBXYBase(on: root)
        addBXYShadow(on: root)
        polishSoftHipStrapMossCrestMaterials(on: root)
    }

    private static func addBXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHipStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXYStems(on root: SCNNode) {
        if root.childNode(withName: "htBXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHipStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHipStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXYBees(on root: SCNNode) {
        if root.childNode(withName: "htBXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHipStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXYDew(on root: SCNNode) {
        if root.childNode(withName: "htBXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHipStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHipStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHipStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXYStone(on root: SCNNode) {
        if root.childNode(withName: "htBXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHipStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHipStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHipStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXYBase(on root: SCNNode) {
        if root.childNode(withName: "htBXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHipStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHipStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHipStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
