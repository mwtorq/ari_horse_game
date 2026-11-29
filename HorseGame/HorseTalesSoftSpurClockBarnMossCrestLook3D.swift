import SceneKit
import UIKit

/// Soft HT SoftSpurClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICCBlooms(on: root)
        addICCStems(on: root)
        addICCLeaves(on: root)
        addICCBees(on: root)
        addICCDew(on: root)
        addICCGrass(on: root)
        addICCButterfly(on: root)
        addICCStone(on: root)
        addICCSoil(on: root)
        addICCCloth(on: root)
        addICCBase(on: root)
        addICCShadow(on: root)
        polishSoftSpurClockBarnMossCrestMaterials(on: root)
    }

    private static func addICCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICCStems(on root: SCNNode) {
        if root.childNode(withName: "htICCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICCBees(on root: SCNNode) {
        if root.childNode(withName: "htICCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICCDew(on root: SCNNode) {
        if root.childNode(withName: "htICCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICCGrass(on root: SCNNode) {
        if root.childNode(withName: "htICCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICCStone(on root: SCNNode) {
        if root.childNode(withName: "htICCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICCSoil(on root: SCNNode) {
        if root.childNode(withName: "htICCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICCCloth(on root: SCNNode) {
        if root.childNode(withName: "htICCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICCBase(on root: SCNNode) {
        if root.childNode(withName: "htICCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICCShadow(on root: SCNNode) {
        if root.childNode(withName: "htICCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
